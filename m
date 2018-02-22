From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_10: init at 1.10 and set as default
Date: Thu, 22 Feb 2018 11:44:06 +0000
Message-ID: <35330.rc169931312@nixpkgs.nixlore.dev>
In-Reply-To: <35330.patch.394981c23677@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev> <35330.patch.394981c23677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330#discussion_r169931312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/remove-test-pie.patch b/pkgs/development/compilers/go/remove-test-pie.patch
> @@ -0,0 +1,38 @@
> [...]
> + 	// sync tests
> + 	t.tests = append(t.tests, distTest{
> + 		name:    "sync_cpu",
> +@@ -705,11 +690,11 @@
> + 			heading: "API check",
> + 			fn: func(dt *distTest) error {
> + 				if t.compileOnly {
> +-return nil

oh looks like `gofmt` has added this. I will remove it after borg's first trial.
