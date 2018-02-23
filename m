From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Fri, 23 Feb 2018 18:36:12 +0000
Message-ID: <33620.c368099189@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368099189
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question, I wish I had been more specific in my commit message back when I originally look at this... I didn't remember at first! :)

-----------

They moved from ifconfig to ip (from iproute2), rewriting the script quite a bit.

The patch fixed "flushing" the interface, the new script uses commands like:

```
            # alias IP may have changed => flush it
            ${ip} -4 addr flush dev ${interface} label ${interface}:0
```

instead of the problematic `ifconfig $interface inet 0 down` replaced by this patch.
