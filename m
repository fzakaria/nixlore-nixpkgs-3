From: "drcrook1" <drcrook1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Sun, 31 Jul 2016 15:13:03 +0000
Message-ID: <5236.c236435389@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-236435389
X-GitHub-Login: drcrook1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution for Windows?  I've added ffmpeg's bin directory to my path, doesn't appear to work on many videos.  here is a sample non working video: https://www.youtube.com/watch?v=YYEQqnvFwqQ 

Here is some code:
options = {
    'format': 'bestaudio/best', # choice of quality
    'extractaudio' : True,      # only keep the audio
    'audioformat' : "mp3",      # convert to mp3 
    'outtmpl': 'C:\projects\LanguagePredictor\data\audio\english\%(id)s.mp3',   #name
    'noplaylist' : True,        #  download single, not playlist
}

with youtube_dl.YoutubeDL(options) as ydl:
    ydl.download(['https://www.youtube.com/watch?v=b-quxIvj87k'])
