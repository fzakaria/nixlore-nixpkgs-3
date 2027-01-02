From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weaviate: security issues < 1.39.3
Date: Sat, 02 Jan 2027 13:47:34 +0000
Message-ID: <610595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610595
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0038)

## [CVE-2026-162909](https://tracker.security.nixos.org/suggestions/by-id/103798) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162909))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Weaviate before 1.39.3 does not enforce RBAC on the target …**
Weaviate before 1.39.3 does not enforce RBAC on the target of a GraphQL nearObject search. The resolver authorizes read_data only for the collection being searched, whereas the beacon in nearObject may name an object in a different collection; the shared vector lookup then loads that object's vector through an internal repository call with no principal and no second authorization check. An authenticated user with read_collections plus create_data and read_data on one collection, who knows the collection name and UUID of an object in a collection they cannot read, can insert chosen probe vectors into their own collection and issue a nearObject search whose beacon names the protected object. The returned distances allow the protected object's stored (normalized) vector to be reconstructed, even though a direct read of the same object is denied with 403.

### References

- https://github.com/weaviate/weaviate/pull/12930 (`patch`)
- https://github.com/weaviate/security-hall-of-fame (`related`)
- https://github.com/weaviate/weaviate/releases/tag/v1.39.3 (`release-notes`)

## [CVE-2026-162908](https://tracker.security.nixos.org/suggestions/by-id/103924) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162908))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**Weaviate before 1.39.3 does not validate the apiEndpoint setting of …**
Weaviate before 1.39.3 does not validate the apiEndpoint setting of the text2vec-google, multi2vec-google, and generative-google modules. The value is used directly as the host of outbound Vertex AI / Gemini requests, and the operator's Google credential is attached unconditionally as a bearer token. A user with schema-write access can set apiEndpoint in a class's moduleConfig, and a user with only query access can supply it as an inline parameter in a generative-google GraphQL request, causing the server to send the Google API key, or, when USE_GOOGLE_AUTH is enabled, a cloud-platform-scoped GCP OAuth2 access token, to an attacker-controlled host (SSRF). The existing baseURL validation added for other providers did not cover this field.

### References

- https://github.com/weaviate/weaviate/pull/12961 (`patch`)
- https://github.com/weaviate/security-hall-of-fame (`related`)
- https://github.com/weaviate/weaviate/releases/tag/v1.39.3 (`release-notes`)

## Affected packages

- `weaviate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+weaviate+in%3Atitle))
  - 1.41.3@master
  - 1.39.2@release-26.11

## Affected package maintainers

@kamadorueda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610595
