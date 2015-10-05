From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added libcxxabi workaround
Date: Mon, 05 Oct 2015 07:54:50 +0000
Message-ID: <10093.c145455296@nixpkgs.nixlore.dev>
In-Reply-To: <10093@nixpkgs.nixlore.dev>
References: <10093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10093#issuecomment-145455296
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga we had a misunderstanding, locally I can play both dota 2 and civ 5 when libstdc++.so and libc++abi.so are not being exported. libstdc++.so is being exported as a workaround for an issue that doesn't effect everyone, but this export breaks Civ 5.
If the libc++abi.so export is removed and the libstdc++.so export is made optional, those who are not effected by [this](https://github.com/ValveSoftware/steam-for-linux/issues/3801) bug will be able to play Civ 5.
