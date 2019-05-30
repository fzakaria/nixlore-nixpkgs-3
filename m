From: "onixie" <onixie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Thu, 30 May 2019 13:34:47 +0000
Message-ID: <59364.c497331038@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-497331038
X-GitHub-Login: onixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue and it is fatal. I find certmgr is looping at a failure of no IP SAN.

![image](https://user-images.githubusercontent.com/817073/58636145-9ac55700-832a-11e9-9b50-594c81ed0ac0.png)

My configuration is like
```
  services.kubernetes = {
   roles = ["master"];
   masterAddress = "10.0.5.2";
  };
```

Any idea to solve this problem?
