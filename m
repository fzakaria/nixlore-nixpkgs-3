From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Wed, 09 Jan 2019 18:18:08 +0000
Message-ID: <53451.c452799915@nixpkgs.nixlore.dev>
In-Reply-To: <53451@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#issuecomment-452799915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrVanDalo Thanks! I've only tested VSTs, controller and tracks switching :frowning: You're correct that I've broke file dialogs. `runtimeDependencies` add dependencies to RPATH, while we need them in PATH, so I've reverted that change.
In addition, I see that bitwig-studio1 misses ffmpeg in PATH, so its impossible to drag&drop mp3 files from files panel onto audio track. Added it, now that function works (tracks playback also works).
