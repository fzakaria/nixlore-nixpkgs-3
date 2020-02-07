From: "Ortega-Dan" <Ortega-Dan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: no suspend or hibernate from menu
Date: Fri, 07 Feb 2020 21:47:29 +0000
Message-ID: <40251.c583629359@nixpkgs.nixlore.dev>
In-Reply-To: <40251@nixpkgs.nixlore.dev>
References: <40251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40251#issuecomment-583629359
X-GitHub-Login: Ortega-Dan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
If your system is already supporting hibernation (let's say it actually hibernates after executing in terminal: systemctl hibernate) then you are able to create a .desktop file with the hibernation and place it in your .local/share/applications under your user's home directory .... then you can hibernate from the search ..
![image](https://user-images.githubusercontent.com/24926168/74068101-be1bc800-49c8-11ea-8803-d2c057386d49.png)


Being more specific what you do is:
first open a terminal and make sure you are able to actually hibernate
![image](https://user-images.githubusercontent.com/24926168/74068155-ea374900-49c8-11ea-91c5-e297f9687274.png)

if so ... just create a text file called: hibernate.desktop with the following content:
## content starts here:
[Desktop Entry]
Version=1.0
Terminal=false
Type=Application
Name=System Hibernate
Exec=systemctl hibernate
Icon=/your/own/path/to/the/image/you/are/going/to/use/as/icon.png
## content ends here

Then place that file under /home/[replaceByYourUsername]/.local/share/applications

And then you are able to hit search, look for hiber... and hit enter.
