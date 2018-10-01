From: "jvican" <jvican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Mon, 01 Oct 2018 15:48:11 +0000
Message-ID: <19231.c425957982@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-425957982
X-GitHub-Login: jvican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following worked for me too (thanks to https://wiki.archlinux.org/index.php/intel_graphics#DRI3_issues and @Mic92's suggestion):
```
  videoDrivers = [ "intel" ];                                                                                                                                                                        
  deviceSection = ''                                                                            
    Option "DRI" "2"                                                                            
    Option "TearFree" "true"                                                                    
  '';
```
