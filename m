From: "Icerius" <Icerius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Sun, 21 Apr 2019 12:56:39 +0000
Message-ID: <59364.c485249482@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-485249482
X-GitHub-Login: Icerius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cawilliamson for the reply.

Based on the original bug report from @apeyroux it does not seem to be the case that he is running master and node on the same box since his he only specifies role master and he does not mention how he set masterAddress.

It is true that @zarelit seems to be running master and node on the same box with localhost as masterAddress. 
A question for @zarelit, did you start your configuration with localhost or did you first try with masterAddress = "tsundoku.lan"
The reason I ask is that I see the message "certificate is valid for tsundoku.lan, not localhost" and when I got a similar message it was because the certificate that had been generated had incorrect info and I had to clean out the old certificates (the reason for step 2 in my description which I was able to do since it was a clean setup).
I see you tries setting masterAddress to tsundoku.lan after having it localhost, what does tsundoku.lan resolve too on the machine?

Regarding the error you are seeing @cawilliamson it seems to also be because of incorrectly generated certificates. Did you start with masterAddress localhost or start with 127.0.0.1 and then move to localhost?
