From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Sat, 18 May 2019 05:01:11 +0000
Message-ID: <57712.c493648732@nixpkgs.nixlore.dev>
In-Reply-To: <57712@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#issuecomment-493648732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij  Hi! Did you get a chance to look into jack1 promiscuous mode?
Meanwhile I've reworked this module to make it more robust and simpler to maintain.
1. Removed user service. Because of #21460 and also for simplicity and maintainability
2. Added loopback device option in addition to ALSA PCM plugin. Makes setup work in sandboxed environments like Steam
3. Added session option so user could do initialization here. Default session just starts a2jmidid if JACK2 is used
4. Used jack_wait and jack_lsp to check for server/port availability instead of unreliable delays in services
5. JACK service is now brought not by sound.target but by udev rule when real sound card appears in order not to trigger on loopback device availability
