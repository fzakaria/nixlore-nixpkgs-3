From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_drivers_glvnd: init
Date: Sun, 28 Jan 2018 23:40:33 +0000
Message-ID: <34282.c361107299@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361107299
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel, better to have `libglvnd` as "default" `libGL` provider, used to build all software (it have fewer dependencies, than `mesa-nonglu`, so will be build faster and earlier, so more packages would be built on CI).  

Real backend can still be dispatched via `/run/opengl-driver` symlink. (Backend can be `buildEnv` of libglvnd enabled mesa and other libglvnd capable implementations. In worst cases user can force real `libGL` from any non-glvnd compatible package, including old-style mesa builds).
