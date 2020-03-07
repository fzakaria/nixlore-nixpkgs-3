From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 12:47:19 +0000
Message-ID: <81940.c596084740@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#issuecomment-596084740
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm under the impression this is a shorthand syntax for what should be written as:

https://dev.mysql.com/doc/refman/5.7/en/mysqldump.html#option_mysqldump_quick

> Can you please provide `/nix/store/2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup`?

```
#!/nix/store/8gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin/bash -e

# Wait until the MySQL server is available for use
count=0
while [ ! -e /run/mysqld/mysqld.sock ]
do
    if [ $count -eq 30 ]
    then
        echo "Tried 30 times, giving up..."
        exit 1
    fi

    echo "MySQL daemon not yet started. Waiting for 1 second..."
    count=$((count++))
    sleep 1
done

if [ -f /tmp/mysql_init ]
then

# Execute initial script
# using toString to avoid copying the file to nix store if given as path instead of string,
# as it might contain credentials
cat /nix/store/36wz42cljwgx94kba5pgfavrkjw57g61-mysql_init.sql | /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql -u root -N
    rm /tmp/mysql_init
fi
```
```
l /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql
ls: невозможно получить доступ к '/nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql': No such file or directory
```

> @Izorkin it is very true that RFC42 doesn't let you hand craft beautiful configuration files which is disappointing to you. I don't know how to address this. I think you should mention this in [NixOS/rfcs#42](https://github.com/NixOS/rfcs/pull/42) for a discussion point. Any comment @Infinisil?

You can process the block while maintaining the layout of the lines from the configuration?
