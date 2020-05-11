From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] python.pkgs.mycroft-precise: init at 2020-02-14
Date: Mon, 11 May 2020 20:25:00 +0000
Message-ID: <87621.c626940701@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621#issuecomment-626940701
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to play with this, clone the community data repository at `https://github.com/MycroftAI/precise-community-data` and use one of the models. For example if you've cloned the repo to `~/repos/Precise-Community-Data` and unpacked the `computer` model under `computer/model`, you can use `precise-engine` to detect the hotword in their sample data:
```
result/bin/precise-engine ~/repos/Precise-Community-Data/computer/models/computer-en-0.2.0-20190814-eltocino/computer-en.pb < ~/repos/Precise-Community-Data/computer/en/computer-en-117c2f25-4ab5-4620-84c4-84cf1bb7af49.wav
```
you should see an activation above 0.5 for their samples (currently that is not the case). Alternatively you can try it with your microphone's input:
```
result/bin/precise-listen -b ~/repos/Precise-Community-Data/computer/models/computer-en-0.2.0-20190814-eltocino/computer-en.pb
```
a `!` should pop up when you say the word "computer" (it currently doesn't though).
