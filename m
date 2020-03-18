From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Wed, 18 Mar 2020 23:22:59 +0000
Message-ID: <82892.rc394694244@nixpkgs.nixlore.dev>
In-Reply-To: <82892.patch.184cd63de381@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev> <82892.patch.184cd63de381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#discussion_r394694244
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jams/default.nix b/pkgs/development/python-modules/jams/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +      "A JSON Annotated Music Specification for Reproducible MIR Research";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ jmorag ];
> +  };
> +
> +  buildInputs =
> +    [ pandas sortedcontainers jsonschema numpy six decorator mir_eval future ];
> +  doCheck = false;

python modules go into propagatedBuildInputs.

Meta section usually is last in an expression

why no tests?
```suggestion
  propagatedBuildInputs =
    [ pandas sortedcontainers jsonschema numpy six decorator mir_eval future ];
  doCheck = false;
  
  meta = with stdenv.lib; {
    homepage = "https://github.com/marl/jams";
    description =
      "A JSON Annotated Music Specification for Reproducible MIR Research";
    license = licenses.isc;
    maintainers = with maintainers; [ jmorag ];
  };
```
