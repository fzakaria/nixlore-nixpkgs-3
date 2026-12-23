From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Message template injection in the MCP integration
Date: Wed, 23 Dec 2026 14:46:17 +0000
Message-ID: <606473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606473
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4122)

## [CVE-2026-156489](https://tracker.security.nixos.org/suggestions/by-id/98287) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156489))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Message template injection in the MCP integration**
When an application instrumented with logfire.instrument_mcp() from the Logfire Python SDK calls a tool of an MCP server, the name of the tool is used as part of the message template of the created span. As this name is provided by the MCP server, the message template used by Logfire can be controlled by the server, which can result in denial of service or arbitrary code execution.

With version 1 of the mcp package, instrument_mcp() wraps the BaseSession.send_request() method to create a span for every request. For tool calls, the wrapper appends the name of the tool to the string passed to Logfire.span() as the message template, which is then formatted using the attributes of the span. These attributes include the request object. Logfire message templates follow the str.format() syntax, meaning fields can perform attribute and item lookups on these attributes, and can specify a format spec.

A tool call is affected if the MCP server isn't trusted and the tool is called using the name advertised by the server, for example when the application lists the tools of the server with session.list_tools() and passes one of the returned names to session.call_tool(). Version 2 of the mcp package isn't affected, as instrument_mcp() does nothing there. The Claude Agent SDK integration built the message template of tool spans in a similar way, and was fixed in the same commit.

Affected are applications using logfire.instrument_mcp() with version 1 of the mcp package, and calling tools of MCP servers they don't trust (such as remote or sandboxed servers). The impact is data disclosure if the attacker gains access to the formatted logs, arbitrary code execution under some conditions, and denial of service with certain complex string formatting patterns.

The issue was fixed in commit 473677179b1e47308fcd87210ef2177e1caa8ac5. Message template formatting was further restricted in commits 137643a582fe978e122ece1a5c5bdd6e09ab91dc (6.0.1) and 0cac3ba7a049686b329ab334343e820dac593788 (6.1.0).

As a workaround, only connect to trusted MCP servers, or validate the names of the tools (e.g. against the [a-zA-Z0-9_-]+ pattern) before calling them.

### References

- https://pypi.org/project/mcp/
- https://docs.python.org/3/library/string.html#formatstrings
- https://github.com/pydantic/logfire/security/advisories/GHSA-rgqf-mf77-7rcf (`vendor-advisory`)
- https://pydantic.dev/docs/logfire/api/logfire/#logfire.Logfire.instrument_mcp
- https://github.com/pydantic/logfire/commit/0cac3ba7a049686b329ab334343e820dac593788
- https://github.com/pydantic/logfire/commit/137643a582fe978e122ece1a5c5bdd6e09ab91dc
- https://github.com/pydantic/logfire/commit/473677179b1e47308fcd87210ef2177e1caa8ac5
- https://github.com/pydantic/logfire/blob/v6.0.0/logfire-sdk/logfire/_internal/integrations/mcp.py#L30
- https://github.com/pydantic/logfire/blob/v6.0.0/logfire-sdk/logfire/_internal/integrations/mcp.py#L58
- https://github.com/pydantic/logfire/blob/v6.0.0/logfire-sdk/logfire/_internal/integrations/mcp.py#L75-L78

## Affected packages

- `python313Packages.logfire` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.logfire+in%3Atitle))
  - 4.41.0@master
  - 4.6.0@release-26.05
  - 4.41.0@release-26.11
- `python314Packages.logfire` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.logfire+in%3Atitle))
  - 4.41.0@master
  - 4.6.0@release-26.05
  - 4.41.0@release-26.11

## Affected package maintainers

@de11n, @DESPsyched

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606473
