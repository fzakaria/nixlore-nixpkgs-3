From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 13 Jun 2020 03:26:48 +0000
Message-ID: <19231.c643561205@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-643561205
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... I was wrong, tearing was also fixed with:
```
  deviceSection = ''                                                                            
    Option "DRI" "3"                                                                            
    Option "TearFree" "true"                                                                    
  '';
```
It does not work if I remove the `DRI` explicit line... weird?
