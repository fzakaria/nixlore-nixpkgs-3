From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is unable to connect to pulseaudio
Date: Sat, 12 May 2018 12:54:56 +0000
Message-ID: <39635.c388553393@nixpkgs.nixlore.dev>
In-Reply-To: <39635@nixpkgs.nixlore.dev>
References: <39635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39635#issuecomment-388553393
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnchildren I tried doing this, still no difference, here are my configs for reference
```
  hardware.pulseaudio = {
    enable = true;
    support32Bit = true;
    tcp = {
      enable = true;
      anonymousClients.allowedIpRanges = ["127.0.0.1"];
    };
  };
```
```
  services.mopidy = {
    enable = true;
    extensionPackages = [ pkgs.mopidy-spotify];
    configuration = ''
      [spotify]
      enabled = true
      username = <REMOVED>
      password = <REMOVED>

      client_id = <REMOVED>
      client_secret = <REMOVED>

      bitrate = 320

      [audio]
      output = pulsesink server=127.0.0.1
    '';
  };
```
EDIT NVM, had to reboot and now its working. Closing ticket
