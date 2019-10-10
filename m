From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: add new emulator dependencies
Date: Thu, 10 Oct 2019 06:07:58 +0000
Message-ID: <70857.c540392968@nixpkgs.nixlore.dev>
In-Reply-To: <70857@nixpkgs.nixlore.dev>
References: <70857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70857#issuecomment-540392968
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dbus` and `libxcb` are needed if we want to use emulator toolbar, without them emulator crashes if we press any toolbar button. However it is not enough by itself there are missing qt dependencies/resources that cause crash (see original issue #70844 for stacktrace). I tried to add qtbase and qtwebengine to LD_LIBRARY_PATH but it didn't help. Probably need to specify path to qtwebengine's resources, but I'm not sure how.
