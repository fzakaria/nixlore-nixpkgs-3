From: "docum3nt" <docum3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abcde missing Perl dependencies
Date: Fri, 28 Feb 2020 16:30:16 +0000
Message-ID: <41789.c592590891@nixpkgs.nixlore.dev>
In-Reply-To: <41789@nixpkgs.nixlore.dev>
References: <41789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41789#issuecomment-592590891
X-GitHub-Login: docum3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken anyway. I just tried `cpan install WebService::MusicBrainz::Release` and it install a huge bunch of stuff but ended up with:

      BFAIST/WebService-MusicBrainz-0.94.tar.gz
      Has already been unwrapped into directory /home/peter/.cpan/build/WebService-MusicBrainz-0.94-1
    Configuring B/BF/BFAIST/WebService-MusicBrainz-0.94.tar.gz with Build.PL
    Created MYMETA.yml and MYMETA.json
    Creating new 'Build' script for 'WebService-MusicBrainz' version '0.94'
      BFAIST/WebService-MusicBrainz-0.94.tar.gz
      /usr/bin/perl Build.PL --installdirs site -- OK
    Running Build for B/BF/BFAIST/WebService-MusicBrainz-0.94.tar.gz
    Building WebService-MusicBrainz
      BFAIST/WebService-MusicBrainz-0.94.tar.gz
      ./Build -- OK
    Running Build test
    t/Artist.t ........ 1/? URL (http://musicbrainz.org/ws/1/artist/4eca1aa0-c79f-481b-af8a-4a2d6c41aa5c?type=xml) Request Failed - Code: 410 Error: Gone
    # Tests were run but no plan was declared and done_testing() was not seen.
    # Looks like your test exited with 255 just after 3.
    t/Artist.t ........ Dubious, test returned 255 (wstat 65280, 0xff00)
    All 3 subtests passed 
    t/Label.t ......... ok   
    t/Release.t ....... 1/? URL (http://musicbrainz.org/ws/1/release/?type=xml&title=Van+Halen) Request Failed - Code: 410 Error: Gone
    # Tests were run but no plan was declared and done_testing() was not seen.
    # Looks like your test exited with 255 just after 3.
    t/Release.t ....... Dubious, test returned 255 (wstat 65280, 0xff00)
    All 3 subtests passed 
    t/ReleaseGroup.t .. ok   
    t/Track.t ......... ok   
    
    Test Summary Report
    -------------------
    t/Artist.t      (Wstat: 65280 Tests: 3 Failed: 0)
      Non-zero exit status: 255
      Parse errors: No plan found in TAP output
    t/Release.t     (Wstat: 65280 Tests: 3 Failed: 0)
      Non-zero exit status: 255
      Parse errors: No plan found in TAP output
    Files=5, Tests=15,  7 wallclock secs ( 0.03 usr  0.01 sys +  0.52 cusr  0.07 csys =  0.63 CPU)
    Result: FAIL
    Failed 2/5 test programs. 0/15 subtests failed.
      BFAIST/WebService-MusicBrainz-0.94.tar.gz
      ./Build test -- NOT OK
    //hint// to see the cpan-testers results for installing this module, try:
      reports BFAIST/WebService-MusicBrainz-0.94.tar.gz
    $

I'm not a Perlie, so I have no idea how to report this or where to fix it.
