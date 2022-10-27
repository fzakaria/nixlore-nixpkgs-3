From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc: Service fails to restart on host configuration changes
Date: Thu, 27 Oct 2022 14:25:23 +0000
Message-ID: <66431.c1293605610@nixpkgs.nixlore.dev>
In-Reply-To: <66431@nixpkgs.nixlore.dev>
References: <66431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66431#issuecomment-1293605610
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that my problem can be solved via 

```
  # Start the unit for adding addresses if Tinc is started
  systemd.services."tinc.${networkName}".wants = [ "network-addresses-tinc.${networkName}.service" ];
  # Stop the unit for adding addresses if Tinc is stopped or restarted
  systemd.services."network-addresses-tinc.${networkName}".partOf = [ "tinc.${networkName}.service" ];
  # Start the unit for adding addresses after the Tinc device is added
  systemd.services."network-addresses-tinc.${networkName}".after = [ "sys-subsystem-net-devices-tinc.${networkName}.device" ];
```

And this is mentioned in the [wiki](https://nixos.wiki/wiki/Tinc).

So this PR seems not necessary for my case.
