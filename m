From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Wed, 30 Oct 2019 09:45:13 +0000
Message-ID: <68628.rc340514128@nixpkgs.nixlore.dev>
In-Reply-To: <68628.rc338523156@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.rc338523156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r340514128
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "622e3a7796ef861ba21e42231b49c18d00d75f03eaf3f01a2b7687be7568e2ec";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"

@FRidh , Please suggest what should be the alternate to this. This done to  get rid of the problem https://github.com/mapproxy/mapproxy/issues/424

Thanks in advance.
