From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Tue, 27 Oct 2020 08:59:28 +0000
Message-ID: <41000.c717091003@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-717091003
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox with builtins you don’t need to use NIX_CURL_FLAGS, you just need to set netrc-file and extra-sandbox-paths

Not that nix-prefetch-X scripts don’t use builtins so they can’t make use of netrc-file. But I avoid having to use these scripts by using niv: https://github.com/nmattia/niv (I use it mainly with private GitHub repos)
