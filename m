From: "Mirroregg123" <Mirroregg123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solr trys to create own log-folder in the store
Date: Mon, 09 Mar 2020 10:01:07 +0000
Message-ID: <81732.c596435337@nixpkgs.nixlore.dev>
In-Reply-To: <81732@nixpkgs.nixlore.dev>
References: <81732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81732#issuecomment-596435337
X-GitHub-Login: Mirroregg123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 
I "installed" solr indeed as a service.
After enabling the service with the written options, I'm able to execute `solr start`, with the mentioned error, but I understand, that I might don't want to do this at all, rather then working with systemd.

The current situation is that I tried `systemctl start solr.service` and now I have a web-application at [http://localhost:5555](url) 

So this is great. Still I'm a bit puzzled by the following.

In the web application I'm not able to create a new core. Hence I tried (successfully) doing this on the terminal with
```
sudo -u solr solr create_core -c new_core
```

Successfully means, that I have now a folder `/var/lib/solr/data/new_core`. And the core is also displayed in the web application. 
(Short remark: just `solr create_core -c new_core` failed with `ERROR: Failed to create new core instance directory: /var/lib/solr/data/new_core`)

So in this case `solr` really works on the specified path.

For my current task I'm satisfied with the situation and close the ticket. Thanks for the assist.
