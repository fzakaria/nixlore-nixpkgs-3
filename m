From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: enable structuredAttrs for go packages requiring checkFlags changes
Date: Fri, 25 Dec 2026 18:58:17 +0000
Message-ID: <606561.c8074020805@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561#issuecomment-8074020805
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606561`
Commit: `b0523aafed8adffe745bd2bf4927d2e212282c2c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gitlab-release-cli

  ✅ 4 packages built:

- forgejo-runner
- gose
- opentelemetry-collector-builder
- tfmigrate

---

gitlab-release-cli
<pre>Building subPackage ./cmd/release-cli
Building subPackage ./internal/app
Building subPackage ./internal/commands
Building subPackage ./internal/flags
Building subPackage ./internal/gitlab
Building subPackage ./internal/testhelpers
buildPhase completed in 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	gitlab.com/gitlab-org/release-cli/internal/app	0.112s
ok  	gitlab.com/gitlab-org/release-cli/internal/commands	0.019s
--- FAIL: TestAssetMarshaller (0.00s)
    --- FAIL: TestAssetMarshaller/malformed_array_of_assets (0.00s)
        asset_marshaller_test.go:123:
            	Error Trace:	/build/source/internal/gitlab/asset_marshaller_test.go:123
            	Error:      	&quot;1 error occurred:\n\t* invalid array of assets: \&quot;[\\\&quot;fake_asset\\\&quot;, \\\&quot;another_fake_asset\\\&quot;]\&quot; json: cannot unmarshal string into .0 of type gitlab.Link\n\n&quot; does not contain &quot;json: cannot unmarshal string into Go value of type gitlab.Link&quot;
            	Test:       	TestAssetMarshaller/malformed_array_of_assets
FAIL
FAIL	gitlab.com/gitlab-org/release-cli/internal/gitlab	0.030s
FAIL</pre>
