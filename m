From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 15:51:44 +0000
Message-ID: <76542.c632765185@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-632765185
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR to resolve the merge conflict.

> If I get this right, it's just nss being broken, and it'd preferrable to have these records provided by nss-myhostname, as discussed in #10183?

@flokli could you explain that a bit more? I've only had a quick look at #10183 but that looks to me like the changes to `/etc/hosts` (as in this PR) are the important part that fixes the issue.

Also: It shouldn't be possible to fix this via `myhostname` as it is queried after `/etc/hosts`:
```bash
$ cat /etc/nsswitch.conf | grep hosts
hosts:     files mymachines dns myhostname
```

Personally I think that this approach is the best way to go and it should (almost) always work (of course there are corner cases if users make changes that negate this PR).
Additionally I have yet to notice any drawbacks of this approach apart from the fact that it looks a bit strange to have "duplicate" entries in `/etc/hosts` (of someone is aware of any drawbacks please let me know!).

**I'd really like to finally resolve this long-standing issue.** If someone noticed a bug/regression with this PR I'm happy to take a look and try to find a solution. If someone doesn't like this approach than please make your own PR so that we can properly discuss this. Thanks.

**Edit**:
- I just realized that fixing this via `myhostname` should actually be possible (but I currently don't really want to waste multiple hours again by having a closer look at this)
- "Note: With `networking.enableIPv6 = false;` this will not print the FQDN for `hostname -f`" that's something to be aware of (but should be fixable).
