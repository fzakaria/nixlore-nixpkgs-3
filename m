From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] network-manager: update to 1.0.0
Date: Sat, 17 Jan 2015 23:57:57 +0000
Message-ID: <5754.c70390162@nixpkgs.nixlore.dev>
In-Reply-To: <5754@nixpkgs.nixlore.dev>
References: <5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5754#issuecomment-70390162
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this code in gjs:

```
NMClient.Client.new_async(null, function(obj, result) {
  var client = NMClient.Client.new_finish(result);
  var conn = client.get_primary_connection();
  var dev = conn.get_devices()[0];
  print(dev.interface);
});
```

And I get `wlp3s0` which is my primary wifi connection. Also from the client I get that the manager is running and that networking is active. That's roughly the code of gnome-shell applet, so I can't understand why it doesn't show the applet :(

Debian hasn't yet NM 1.0 and in arch I don't see any particular patch.

NM by itself works quite well, I also see in the journalctl `nm-dispatcher[31733]: Dispatching action 'up' for wlp3s0`.
Probably they messed up something in the NM client library or such. Have to debug more gnome-shell and see why it decided to hide the applet.
