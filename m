From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] synaptics: tapButtons = false config isnt respected
Date: Wed, 28 Oct 2015 19:25:09 +0000
Message-ID: <10609.c151963655@nixpkgs.nixlore.dev>
In-Reply-To: <10609@nixpkgs.nixlore.dev>
References: <10609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10609#issuecomment-151963655
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be considered as an bug.
Expected configure to be written is (See line 14):

<pre>
     disabledTapConfig = ''
       Option "MaxTapTime" "0"
       Option "MaxTapMove" "0"
       Option "TapButton1" "0"
       Option "TapButton2" "0"
       Option "TapButton3" "0"
     '';
</pre>

but empty string is written...
