From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 24 Oct 2019 13:38:21 +0000
Message-ID: <53416.r306554871@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#pullrequestreview-306554871
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work. It's a very big application. I am worried though how we can keep it stable. I imagine that if the pythonEnv is moved to `pkgs.funkwhale`, that we can provide overrides there as needed. It might also be good to provide a NixOS test or lighter tests for the `pkgs.funkwhale` package so we know we don't break it. Maybe we should use the `requirements.txt` to verify deps as well?
Hook to test against a `requirements.txt` file. https://github.com/NixOS/nixpkgs/pull/71908
