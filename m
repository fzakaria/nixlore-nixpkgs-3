From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN: custom start command
Date: Thu, 01 Jun 2017 17:32:54 +0000
Message-ID: <26255.c305564665@nixpkgs.nixlore.dev>
In-Reply-To: <26255@nixpkgs.nixlore.dev>
References: <26255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26255#issuecomment-305564665
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Enable**/Configure the service as usual and also set something like that:

```
systemd.services.openvpn-foo.serviceConfig.ExecStart = "${pkgs.iproute}/bin/ip netns exec vpn ${pkgs.openvpn}/bin/openvpn --config ${configFile}";
```

where foo is the name of your server. If that does not work. Post the content of your service file:

```
$ systemctl cat openvpn-foo.service
# ...
```

`lib.mkForce "echo 0";` would never work as `echo` is a shell built-in and you always have to pass the full paths to a command in systemd.
