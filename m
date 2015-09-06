From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can no longer use ibus-anthy
Date: Sun, 06 Sep 2015 18:10:21 +0000
Message-ID: <9676.c138104800@nixpkgs.nixlore.dev>
In-Reply-To: <9676@nixpkgs.nixlore.dev>
References: <9676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9676#issuecomment-138104800
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that some variables in `anthy.xml` are not being expanded:
```
» grep exec $IBUS_COMPONENT_PATH/anthy.xml
        <exec>${exec_prefix}/libexec/ibus-engine-anthy --ibus</exec>
        <engines exec="${exec_prefix}/libexec/ibus-engine-anthy --xml" />
```
