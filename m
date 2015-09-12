From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache service module: allow compression
Date: Sat, 12 Sep 2015 09:38:27 +0000
Message-ID: <9407.c139744364@nixpkgs.nixlore.dev>
In-Reply-To: <9407@nixpkgs.nixlore.dev>
References: <9407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9407#issuecomment-139744364
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
i think that **this global flag is a good thing**. **but anyway, if you want it to be vhost specific, we can't use Nix to configure it as there is no vhost abstraction yet, correct?**

# deflate per vhost config

this is how i enabled deflate:

```
    extraModules = [
      { name = "php5"; path = "${pkgs.php}/modules/libphp5.so"; }
      { name = "deflate"; path = "${pkgs.apacheHttpd}/modules/mod_deflate.so"; }
    ];
```

and

```
    virtualHosts =
    [
      {
        hostName = "example.com";
        enableSSL = false;
        extraConfig = ''
          ... many lines ...
          SetOutputFilter DEFLATE
        '';
       ...
```

in the **extraConfig** of the **vhost**.
