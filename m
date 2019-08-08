From: "JosephSalisbury" <JosephSalisbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Thu, 08 Aug 2019 16:46:50 +0000
Message-ID: <63960.rc312136905@nixpkgs.nixlore.dev>
In-Reply-To: <63960.rc308073827@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.rc308073827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r312136905
X-GitHub-Login: JosephSalisbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "${pname}";
> +    rev  = "${version}";
> +    sha256 = "151w8myqxw86vprpzi4hg9dd3s40lr2y1pl4g8xqi21dxlmfz8mx";
> +  };
> +
> +  buildFlagsArray = ''
> +    -ldflags=-X github.com/giantswarm/gsctl/config.Version=${version}
> +    -X github.com/giantswarm/gsctl/config.BuildDate=2019-05-09T09:00:00Z

This is actually broken in latest version, so removed for now. Will re-add (with epoch) in next version.
