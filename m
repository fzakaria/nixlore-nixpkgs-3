From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 13:47:56 +0000
Message-ID: <85861.c618403944@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618403944
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be recreating the account. So it indeed seems youre running into `certificate` ratelimits instead of account rate limits. Would you be so kind to provide logs of the failing renewals? I would ike to know exactly why they are failing.


```
[root@arianvp:/var/lib/acme/.lego]# sha256sum accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/account.json 
b40a96eecd5c6750ea8a3ec59ae8f1b5387057ae3bd84c82cbc01ec0e5a97850  accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/account.json
[root@arianvp:/var/lib/acme/.lego]# sha256sum accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/keys/arian.vanputten@gmail.com.key 
4ce788e135006e243ebf6af8c2f40c44fa3dad4b09deda45abdbbdba8e017701  accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/keys/arian.vanputten@gmail.com.key


[root@arianvp:/var/lib/acme/.lego]# mv techstock.photos techstock.photos.bak.bak

[root@arianvp:/var/lib/acme/.lego]# systemctl restart acme-techstock.photos.service 

[root@arianvp:/var/lib/acme/.lego]# sha256sum accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/account.json 
b40a96eecd5c6750ea8a3ec59ae8f1b5387057ae3bd84c82cbc01ec0e5a97850  accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/account.json
[root@arianvp:/var/lib/acme/.lego]# sha256sum accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/keys/arian.vanputten@gmail.com.key 
4ce788e135006e243ebf6af8c2f40c44fa3dad4b09deda45abdbbdba8e017701  accounts/acme-v02.api.letsencrypt.org/arian.vanputten@gmail.com/keys/arian.vanputten@gmail.com.key


```
