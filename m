From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Tue, 26 Nov 2019 18:24:51 +0000
Message-ID: <73097.rc350908622@nixpkgs.nixlore.dev>
In-Reply-To: <73097@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r350908622
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -4,10 +4,20 @@
> [...]
> +  name
> +, bazelFlags ? []
> +, bazelBuildFlags ? []
> +, bazelFetchFlags ? []
> +, bazelTarget
> +, buildAttrs
> +, fetchAttrs
> +, removeRulesCC ? true

Can you document this argument, please? it seems to be a bit specific to the gvisor use-case?
