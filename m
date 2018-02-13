From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: enable parallel building; allow embed script
Date: Tue, 13 Feb 2018 15:16:39 +0000
Message-ID: <34935.c365297207@nixpkgs.nixlore.dev>
In-Reply-To: <34935@nixpkgs.nixlore.dev>
References: <34935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34935#issuecomment-365297207
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this something like embedding

```
  if exists user-class and option user-class = "iPXE" {
      filename "http://my.web.server/real_boot_script.php";
  } else {
      filename "undionly.kpxe";
  }
```

but inside ipxe, instead of the dhcp server?
