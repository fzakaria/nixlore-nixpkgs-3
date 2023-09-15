From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Fri, 15 Sep 2023 12:03:41 +0000
Message-ID: <65860.c1721163674@nixpkgs.nixlore.dev>
In-Reply-To: <65860@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#issuecomment-1721163674
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can this be used? 

This simple configuration drops me into fluxbox and not surf-display

```nix
{ pkgs, ... }:                                   
{                                                
                                                 
  users.users.user = {                           
    isNormalUser = true;                         
    extraGroups = [ "wheel" ];                   
    initialPassword = "";                        
    home = "/home/user";                         
  };                                             
                                                 
                                                 
  environment.systemPackages = with pkgs; [      
    alacritty                                    
  ];                                             
                                                 
  programs.git.enable = true;                    
  services = {                                   
    openssh.enable = true;                       
    spice-vdagentd.enable = true;                
    qemuGuest.enable = true;                     
                                                 
    xserver = {                                  
      enable = true;                             
                                                 
      desktopManager.surf-display.enable = false;
      windowManager.fluxbox.enable = true;       
      displayManager = {                         
          #defaultSession = "surf-display";      
          autoLogin.enable = true;               
          autoLogin.user = "user";               
      };                                         
    };                                           
  };                                                                                           
}                                                

```
