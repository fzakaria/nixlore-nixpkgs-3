From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 05 May 2015 15:30:15 +0000
Message-ID: <7696.c99116280@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-99116280
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that server can not find the correct monitor device:
[     4.099](**) |   |-->Device "Device-nvidia[0]"
[     4.099](==) No monitor specified for screen "Screen-nvidia[0]".
    Using a default monitor configuration.
[     4.099](**) Option "AllowMouseOpenFail" "on"

....

[     4.111](EE) No devices detected.
[     4.111](EE) 
Fatal server error:
[     4.111](EE) no screens found(EE) 
[     4.111](EE) 
Please consult the The X.Org Foundation support 

you may need to add monitor specification in your screen section and add a monitor section. You may also need to specify your monitor parameters.
