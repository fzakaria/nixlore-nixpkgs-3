From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: beta-20160915 -> beta-20160929
Date: Sat, 01 Oct 2016 08:07:06 +0000
Message-ID: <19111.rc81445946@nixpkgs.nixlore.dev>
In-Reply-To: <19111.patch.002e23fcc245@nixpkgs.nixlore.dev>
References: <19111@nixpkgs.nixlore.dev> <19111.patch.002e23fcc245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19111#discussion_r81445946
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/deps.nix b/pkgs/servers/sql/cockroachdb/deps.nix
> @@ -95,17 +95,17 @@
>      fetch = {
>        type = "git";
>        url = "https://github.com/cockroachdb/cockroach";

This could be removed as it would be fetched from `default.nix` already. `go2nix` before **1.1.1** didn't check this and cloud provide duplicates in `default.nix` and `deps.nix` like this one. What version of `go2nix` did you use for this update?
