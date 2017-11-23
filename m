From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Thu, 23 Nov 2017 18:07:51 +0000
Message-ID: <26090.rc152856156@nixpkgs.nixlore.dev>
In-Reply-To: <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev> <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#discussion_r152856156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feedreader/default.nix b/pkgs/applications/networking/feedreaders/feedreader/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "jangernert";
> +    repo = pname;
> +    rev = "v" + version;
> +    sha256 = "1jz4jlda1a7nfa2wjizmivh6bpdrprnhnxdcgj7wip71888rzbmy";
> +  };
> +
> +  buildInputs = [
> +    cmake curl gettext glib json_glib libaccounts-glib libnotify libsecret

We want to put things like `cmake` and `gettext` to `nativeBuildInputs`.
