From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Fri, 06 Jul 2018 14:06:32 +0000
Message-ID: <43018.rc200664098@nixpkgs.nixlore.dev>
In-Reply-To: <43018.patch.9059b5227114@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev> <43018.patch.9059b5227114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#discussion_r200664098
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin/bazel-bin/src/scala/com/github/johnynek/bazel_deps
> +      cp gen_maven_deps.sh $out/bin
> +      wrapProgram "$out/bin/gen_maven_deps.sh" --set JAVA_HOME "${jre}" --prefix PATH : ${lib.makeBinPath [ jre ]}
> +      cp bazel-bin/src/scala/com/github/johnynek/bazel_deps/parseproject_deploy.jar $out/bin/bazel-bin/src/scala/com/github/johnynek/bazel_deps
> +    '';
> +  };
> +}

I'm not familiar with buildBazelPackage, but it seems like the meta attribute might be missing here.
