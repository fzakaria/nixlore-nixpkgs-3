From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Fri, 28 Jul 2017 14:49:45 +0000
Message-ID: <27694.c318672462@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318672462
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chpatrick the runtime/buildtime distinction has to do with where the code is supposed to be executed. If it is build-time only it must be compatible with the build machine; if it is run-time it must be compatible with the host machine (using gnu terminology). If `build=host`, then `buildInputs=nativeBuildInputs`.
