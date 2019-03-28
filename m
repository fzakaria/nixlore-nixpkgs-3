From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Thu, 28 Mar 2019 13:26:12 +0000
Message-ID: <40082.rc269999039@nixpkgs.nixlore.dev>
In-Reply-To: <40082.patch.e9bec1adf6d4@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev> <40082.patch.e9bec1adf6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#discussion_r269999039
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -624,6 +624,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      url = http://metadata.ftp-master.debian.org/changelogs/main/d/debianutils/debianutils_4.8.1_copyright;
>    };
>  
> +  sspl = {
> +    shortName = "SSPL";
> +    fullName = "Server Side Public License";
> +    url = https://www.mongodb.com/licensing/server-side-public-license;
> +  };

This lacks a `free = false;`, as the SSPL is not recognized by the OSI and also has been [dropped from Fedora for that reason.](https://www.geekwire.com/2019/mongodbs-licensing-changes-led-red-hat-drop-database-latest-version-server-os/)
