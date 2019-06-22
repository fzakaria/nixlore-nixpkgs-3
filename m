From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 16:42:43 +0000
Message-ID: <62175.c504680696@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-504680696
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FPtje Thanks to @Infinisil I have revised the code and I think it should be acceptable for your needs now. Basic example:
```
services.wordpress = {
  "site1.com" = {
    database.name = "site1";
    virtualHost.adminAddr = "admin@site1.com";
  };
  "site2.com" = {
    database.name = "site2";
    virtualHost.adminAddr = "admin@site2.com";
    extraConfig = ''
      define('WP_MEMORY_LIMIT', 'xxxM');
    '';
  };
};
```
Can you please take a look and if everything is acceptable test it out and let me know how it works for you?
