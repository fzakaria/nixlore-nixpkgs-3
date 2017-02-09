From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access shared folder in virtualbox appliance
Date: Thu, 09 Feb 2017 21:18:29 +0000
Message-ID: <15760.c278776621@nixpkgs.nixlore.dev>
In-Reply-To: <15760@nixpkgs.nixlore.dev>
References: <15760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15760#issuecomment-278776621
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still a problem. I installed NixOS manually, and tried to mount it using this:

```
fileSystems."/vsfTemp" = {
  fsType = "vboxsf";
  device = "Temp";
  options = ["rw"];
}
```

And it turns out that:


- If I turn on automount in VBox, then
  - `/media/sf_Temp` is mounted but accessible only by root
  - `/vsfTemp` is empty and unmounted
- If I turn off automount
  - The VM does not boot at all, systemd entering emergency mode
