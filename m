From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 15:27:08 +0000
Message-ID: <28987.c327520476@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327520476
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So does this `pulse` user not exist in `/etc/passwd`? Sounds like it should:
````
257     (mkIf systemWide {
258       users.extraUsers.pulse = {
259         # For some reason, PulseAudio wants UID == GID.
260         uid = assert uid == gid; uid;
261         group = "pulse";
262         extraGroups = [ "audio" ];
263         description = "PulseAudio system service user";
264         home = stateDir;
265         createHome = true;
266       };
267 
````
