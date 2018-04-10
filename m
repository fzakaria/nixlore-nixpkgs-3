From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Tue, 10 Apr 2018 09:26:37 +0000
Message-ID: <16754.c380034551@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-380034551
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I've tested the following configuration:
```
  containers.test2 = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "10.0.5.1";
    localAddress = "10.0.5.2";
    config = {
    };
  };
  containers.test3 = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "10.0.5.1";
    localAddress = "10.0.5.3";
    config = {
    };
  };
```
I can ping `test2` and `test3` from host machine, I can ping `10.0.5.2` and `10.0.5.3` from both containers, but I can't ping `test2` and `test3` from containers.
