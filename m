From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 16:53:26 +0000
Message-ID: <73061.r314329780@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#pullrequestreview-314329780
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even though #41841 didn't fix the autostart issue, ordering samba after `network.target` does make a lot of sense:
```
       network.target
           This unit is supposed to indicate when network functionality is available, but it is only very weakly defined
           what that is supposed to mean, with one exception: at shutdown, a unit that is ordered after network.target
           will be stopped before the network — to whatever level it might be set up then — is shut down. It is hence
           useful when writing service files that require network access on shutdown, which should order themselves
           after this target, but not pull it in. Also see Running Services After the Network is up[1] for more
           information. Also see network-online.target described above.
```

So this revert should not be merged.

Can you provide a testcase showing the problem? I couldn't get the samba nixos test to fail, so would assume it might be a local service misconfiguration, for example binding on ip adresses there yet.
