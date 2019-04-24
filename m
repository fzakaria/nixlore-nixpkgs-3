From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Wed, 24 Apr 2019 19:54:19 +0000
Message-ID: <59179.rc278291446@nixpkgs.nixlore.dev>
In-Reply-To: <59179.patch.2bcca9271acf@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev> <59179.patch.2bcca9271acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#discussion_r278291446
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -35,6 +35,7 @@ in
>    borgbackup = handleTest ./borgbackup.nix {};
>    buildbot = handleTest ./buildbot.nix {};
>    cadvisor = handleTestOn ["x86_64-linux"] ./cadvisor.nix {};
> +  cassandra = handleTestOn ./cassandra.nix {};

Do you want `handleTest` or `handleTestOn` [ "..." ]?
