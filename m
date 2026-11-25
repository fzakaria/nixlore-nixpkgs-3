From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Wed, 25 Nov 2026 20:40:04 +0000
Message-ID: <589125.c7174010117@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#issuecomment-7174010117
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125204004.BbYf7AhYWGSMSjS-DmVKRD6KyOQJHTEzxF_ZND4p8JE@z>

@iamanaws Thanks for keeping this current. Beyond features, 0.1.12 (= upstream pingdotgg/t3code@ca81b7b97a1c4b91e5ac25768d0f6629f37732fd) carries a batch of security and privacy fixes that 0.1.8 lacks, which may justify prioritizing the merge and a `release-26.11` backport (that branch still has 0.1.8):

- pingdotgg/t3code#39483: secret names could escape the secrets directory (path traversal via relay proof claims, reachable before device approval)
- pingdotgg/t3code#41756: credentials in remote URLs, webhook URLs and GitLab tokens are no longer shown or sent to the wrong host
- pingdotgg/t3code#42299: the server stops reading `~/.codex/auth.json` and `~/.claude.json`. On 0.1.8 both `AnalyticsService` (`getTelemetryIdentity`) and server startup (`getServerOwners`) read them unconditionally, even with our `T3CODE_TELEMETRY_ENABLED=false` wrapper default
- pingdotgg/t3code#42504: MCP apps only get a bridge through the server's handover script
- pingdotgg/t3code#42413: owner-only file mode for the desktop Clerk token
- pingdotgg/t3code#36419: optional approval for new T3 Connect devices

I checked that each is an ancestor of the `v0.1.12` tag. Happy to test on x86_64-linux if useful.

Separately, for upstream issues that are still open (e.g. pingdotgg/t3code#15353, Claude Auto mode skipping escalated approvals), I'd rather not carry out-of-tree patches given upstream's velocity. Instead I plan a follow-up to `nixos/t3code` (#566470) adding a `settings.policy` option that renders `/etc/t3code/policy.json` (upstream's Linux managed-policy path), so users can cap `maxRuntimeMode` and disable `connect`, `webhookTasks` and `previewTunnel` declaratively. Would you be OK with that direction?
