From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Thu, 24 Oct 2019 16:50:59 +0000
Message-ID: <71797.rc338682950@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc337975038@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc337975038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r338682950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secure/default.nix b/pkgs/development/python-modules/secure/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1nbxwi0zccrha6js14ibd596kdi1wpqr7jgs442mqclw4b3f77q5";
> +  };
> +
> +  propagatedBuildInputs = [ maya requests ];
> +
> +  # no tests in release
> +  checkPhase =  ''
> +    python -c 'import secure'

I think the test runner probably changed the directory i was in
