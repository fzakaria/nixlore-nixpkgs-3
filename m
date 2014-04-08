From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Tue, 08 Apr 2014 19:23:41 +0000
Message-ID: <2159.c39890538@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39890538
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gst-plugins-bad` is not in `release.nix`
I'm no expert on hydra, but I believe stuff only gets built if it's in there (or something depending on it).
Perhaps someone can clarify?

I do not think that the fact that `faac` is in buildInputs will prevent it from building.
You can for example use an unfree tool to build a free package. Of course if that tool sticks around in the closure at runtime, that can be a problem, but that would only be visible/knowable when the build finishes. I cannot find that hydra ever even attempted to build gst-plugins-bad, so I'm pretty sure licenses/dependencies don't have anything to do with it in this case.
