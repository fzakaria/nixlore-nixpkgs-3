From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Wed, 24 Aug 2016 22:18:38 +0000
Message-ID: <17933.c242226214@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-242226214
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz My pleasure. :stuck_out_tongue_winking_eye:

The latest changes look mostly good to me, but still a few things are funky:
- I don't think that a user setting `preSetup` or `postSetup` should result in those sections _overriding_ what's currently there. Instead, what's currently in `preSetup` and `postSetup` should just be moved to the main body section. Then, when a user uses `preSetup` and `postSetup`, it will be respectively prepended and appended.
- The `echo bringing the interface!` lines look ugly to me, as journal should already be logging the actual command executions. If this is the way NixOS modules generally work, and you're just following convention, then okay. But if not, it seems unnecessary.

Putting these two points together yields this rearranged section:

```
        script = ''
              ${values.preSetup}
              ip link del dev ${name} 2>/dev/null || true
              ip link add dev ${name} type wireguard
              wg setconf "${name}" ${generateConf name values}
              ${concatStrings (map (ip: ''
              ip address add ${ip} dev "${name}"
              '') values.ips)}
              ip link set up dev "${name}"
              ${concatStrings (flatten (map (peer: (map (ip: ''
              ip route add ${ip} dev "${name}"
              '') peer.allowedIPs)) values.peers))}
              ${values.postSetup}
            '';
```

The descriptions of `postSetup` and `preSetup` should then be updated to reflect this change.

This is my personal opinion on the matter, but if NixOS developers have a good reason for the override behavior instead, I guess that's fine. My only suggestion, then, would be to call it `overridePostSetup` and `overridePreSetup` or the like.
