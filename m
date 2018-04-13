From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Fri, 13 Apr 2018 21:22:18 +0000
Message-ID: <34939.c381263839@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-381263839
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hm. @nlewo did you originally push this because you wanted to run nix inside the docker container?
Because in that case, why not make /nix into a volume for such use-cases?

Personally I’d say `/nix` should be rather static inside images.

@LnL7 If you add a (failing) VM test for your use-case, we can use it for regression testing in the future.
