From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Sun, 19 Feb 2017 10:35:39 +0000
Message-ID: <22760.c280910210@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-280910210
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best course of action for now is to mention in documentation that OpenGL is broken with hardening and wait till Mesa supports GLVND. @cmason37, can you confirm that:

```
virtualization.virtualbox.host.enableHardening = false;
users.extraUsers.alice.extraGroups = [ "vboxusers" ];
```

, where "alice" is substituted by your username, fixes that for you?
