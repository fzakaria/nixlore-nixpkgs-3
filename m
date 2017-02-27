From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Mon, 27 Feb 2017 10:11:55 +0000
Message-ID: <22401.c282679505@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-282679505
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if systemd 233 [1] has an effect on the resume after suspend issue we're seeing with supplicant:

* When units are about to be started an additional check is now done to
   ensure that all dependencies of type BindsTo= (when used in
   combination with After=) have been started. 

[1] https://github.com/systemd/systemd/blob/master/NEWS
