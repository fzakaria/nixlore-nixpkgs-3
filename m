From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: create certificates in subdirectory
Date: Thu, 09 Apr 2020 07:51:06 +0000
Message-ID: <84781.c611385708@nixpkgs.nixlore.dev>
In-Reply-To: <84781@nixpkgs.nixlore.dev>
References: <84781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84781#issuecomment-611385708
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the job @Mic92 

About the suffering, I simply did something like that in startPre (please test it for typos, since I rewrite it from memory, I didn’t keep the hack after applying it):
```
if [ -d /var/lib/acme/.lego/accounts -a ! -d /var/lib/acme/.lego/${cert}/accounts ]; then
  cp -a /var/lib/acme/.lego/accounts /var/lib/acme/.lego/${cert}/accounts
fi
if [ -d /var/lib/acme/.lego/certificates -a ! -d /var/lib/acme/.lego/${cert}/certificates ]; then
  mkdir -p /var/lib/acme/.lego/${cert}/certificates
  cp -a /var/lib/acme/.lego/certificates/${data.domain}.* /var/lib/acme/.lego/${cert}/certificates/
fi
chown -R ${data.user}:${data.group} /var/lib/acme/.lego/${cert}/
```

Also note that, since we have to separate the directories anyway, I decided to use `/var/lib/acme/${cert}/.lego` rather than `/var/lib/acme/.lego/${cert}` to keep everything related to a certificate in a single directory. You might want to change your code considering that...

EDIT: I missed part of your message that you didn’t want migration logic. The second paragraph still stands though
