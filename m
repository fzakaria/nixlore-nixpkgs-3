From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: set `ANDROID_EMULATOR_USE_SYSTEM_LIBS`
Date: Sun, 14 Jan 2018 17:08:11 +0000
Message-ID: <33634.c357526180@nixpkgs.nixlore.dev>
In-Reply-To: <33634@nixpkgs.nixlore.dev>
References: <33634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33634#issuecomment-357526180
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I just managed to have a second look at the problem.

At first, I'm not sure how the `mesa` package solved the problem, I just checked it by killing all state directories of Android Studio in my home directory and recreated the environment using a rebuilt `android-studio` package including `mesa`.
After some more research I found a more suitable solution (https://stackoverflow.com/a/40790339). By adding the `ANDROID_EMULATOR_USE_SYSTEM_LIBS` variable to the wrapper I just managed to get `android-studio` running again and without the change (and cleared state dirs in `~/` the driver errors appeared again.)
