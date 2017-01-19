From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheWrapper broken
Date: Thu, 19 Jan 2017 22:23:14 +0000
Message-ID: <21984.c273917823@nixpkgs.nixlore.dev>
In-Reply-To: <21984@nixpkgs.nixlore.dev>
References: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984#issuecomment-273917823
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the issue that your `ccacheWrapper` no longer affects the *building* of the custom stdenv? That makes sense, and is easily fixable. I earlier made custom stdenvs a custom stage, and in that commit set a default so that overrides only affect the last stage. I can change custom stdenvs stage so that it makes sure the previous stage is also affected by overrides, if you like.
