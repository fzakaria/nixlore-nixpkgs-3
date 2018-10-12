From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 06:40:40 +0000
Message-ID: <48140.c429220948@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#issuecomment-429220948
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek : Some work on top of this PR at: 537ad1a6eb45b7cd599563c5ca0ed5ab782105cd

It is now possible to use either path or text for both  attributes. Fixed some issues, some cleanup here and there. Now defaults to `BasicFileAuthenticationProvider`. It works pretty shiny here. I tested with the following configuration:
```nix
{ lib, config, pkgs, ... }:
{
  services.nixosManual.enable = false;
  services.guacamole.enable = true;
  users.users.root.initialPassword = "root";
  services.mingetty.autologinUser = "root";
  systemd.services."serial-getty@ttyS0".enable = true;
  networking.firewall.enable = false;

  # Should be required/used by the service.
  #services.postgresql.authentication
  #services.postgresql.extraConfig
  services.postgresql.enable = true;
  services.postgresql.port = 5432;

  services.openssh.enable = true;
  services.openssh.passwordAuthentication = true;
  services.openssh.permitRootLogin = "yes";

  # xfreerdp /u:root /p:root /v:localhost:3389
  environment.systemPackages = [ pkgs.freerdp ];
  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "${pkgs.xterm}/bin/xterm";

/*
  services.guacamole.propertiesText = ''
    auth-provider: net.sourceforge.guacamole.net.basic.BasicFileAuthenticationProvider
    guacd-hostname: localhost
    guacd-port: 4822
    enable-websocket: true
  '';
*/

  services.guacamole.propertiesExtraText = ''
    #postgresql-hostname: localhost
    #postgresql-port: 5432
    #postgresql-database: guacamole_db
    #postgresql-username: guacamole_user
    #postgresql-password: changeme
    #postgresql-default-max-connections: 1
    #postgresql-default-max-group-connections: 1
  '';

  #services.guacamole.propertiesFile = "${pkgs.bash}/bin/my_file.txt";
  #services.guacamole.userMappingFile = "${pkgs.bash}/bin/my_file.txt";

  services.guacamole.userMappingText = ''
    <user-mapping>
        <authorize username="user"
            password="pw">
    	    <connection name="example.com">
                <protocol>ssh</protocol>
                <param name="username">root</param>
                <param name="hostname">localhost</param>
                <param name="port">22</param>
            </connection>
            <connection name="another">
                <protocol>rdp</protocol>
                <param name="security">any</param>
                <param name="username">root</param>
                <param name="hostname">localhost</param>
                <param name="port">3389</param>
            </connection>
        </authorize>
    </user-mapping>
  '';
}
```
