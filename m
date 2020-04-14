From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Tue, 14 Apr 2020 13:57:36 +0000
Message-ID: <85223.rc408157039@nixpkgs.nixlore.dev>
In-Reply-To: <85223.rc408155049@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev> <85223.rc408155049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#discussion_r408157039
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme-issue-81842.nix b/nixos/tests/acme-issue-81842.nix
> @@ -0,0 +1,61 @@
> +# When nginx depends on a service that is slow to start up, requesting

Reason I moved it out is because the test is growing rather large... 

yeh the TODOs should be renamed to FUTUREWORK; and they apply to the existing `acme.nix` tests as well; as we're mixing test setup (making sure pebble is talked to instead of letsencrypt prod) and actual testing, whilst this was split up in the past when we were still using boulder
