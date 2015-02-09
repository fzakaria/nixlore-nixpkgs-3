From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An experience with NixOS.
Date: Mon, 09 Feb 2015 11:17:36 +0000
Message-ID: <4952.c73492960@nixpkgs.nixlore.dev>
In-Reply-To: <4952@nixpkgs.nixlore.dev>
References: <4952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-73492960
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy wall of text @gabriel-laddel!

I understand that you fully wanted to underline your points but I would
have been happy with
- you didn't take existing source package management like CPAN into
  account 10 years ago
- you just scan for strings in the build output so you can not be 100%
  sure that the dependency graph is correct
- you invented Nix instead of using something like LISP

Those are your points right, or am I misunderstanding them/missing some?

Package management was indeed not built in from the beginning. The current
approach is to convert instructions to npm and friends into nix package
specifications. AFAIK this is in place for Haskell, Ruby, NodeJS, Python,
Go and maybe Perl, not sure. This works okay but still has problems when
semantics clash. The build flow is something like "generate nix expressions
for dependencies, store in nixpkgs tree next to package and create nix
expression for the package". Because of idempotency it doesn't matter if
dependencies are mentioned many times, if they result in the same inputs
hash they will be reused.

You can think of this as a very lazy static evaluation of needed packages
out of hundreds of thousands of third-party packages. Considering the
alternative of putting Nix expressions in other package management systems,
I think this works pretty well.

Regarding the hash checking, the observation of no problems with it still
stands. Dependency detection is quite robust and has low impact if
incorrect.
- False positives (a dependency is falsely detected) can only be due to
  spurious unused references (it happens and we fix it if found), or 32+ byte
  ascii strings (hash+package name/version) occurring by chance in compiled
  code (extremely unlikely)
- False negatives (a dependency is not detected) can happen if the
  references are not stored in plain text, due to compression or encoding. I
  don't know of this happening in any of nixpkgs.
- The impact of incorrect dependencies is either increasing closure
  size, or missing dependencies when garbage collecting or installing a
  package from binary. The former is hardly problematic, the latter hasn't
  happened yet afaik, despite automatic GC running on many production systems.

So yes, both those things are only 99.9% solutions, but they are gaining 9s
each year. The 100% solution seems infeasible to me in both cases.

For the last point, I think
http://sandervanderburg.blogspot.com/2012/11/on-nix-and-gnu-guix.html
articulates the issues nicely. Personally I prefer the advantages Nix gives
over what Guix gets via Scheme.

Thank you for posting your thoughts, I still believe that NixOS and
ecosystem are awesome and in a good position going forward.

On Sun Feb 08 2015 at 6:51:59 PM Gabriel Laddel notifications@github.com
wrote:

> Note1: I've read NixOS: A Purely Functional Linux Distribution and Nix: A
> Safe and Policy-Free System for Software Devlopment, but not the associated
> PHD thesis. The contents listing didn't indicate that it'd introduce me to
> any new ideas.
>
> Note2: I've ignored forth and apl derivatives in this comment. Anyone
> familiar with will understand why upon reading it.
>
> Note3: I posted and deleted this approximately ~5min ago - sorry, the
> using ``` as blockquote didn't work as expected.
> 
> Fundamentally, package management is composed of graph traversals and
> transformations. The goal that separates NixOS from other package managers,
> reproducible builds, can be rendered as "the ability to save and restore
> unix's dependency graph". This is a neat idea, but the implementation
> merely trades one set of problems for another. Many crucial design
> decisions that should have been throughly discussed were completely
> ignored. For example, nowhere in the design documents is it stated that
> every(?) programming language already has its own package manager(s) with
> its own idiosyncrasies that for the most part don't share concepts or code
> with the others. There are many good questions that originate from this
> fact, were one to acknowledge it. Examples: at what point is appropriate to
> leave package management up to a language's ecosystem? Is there ever a
> reason to? Can maintainers be convinced that the 'nixos way' is a good one
> and that packaging their code with a flag of some sort that produces a nix
> friendly build script is a reasonable request? Are we confident enough in
> nix to spend their time? Given that the NixOS plan is to modify build
> scripts and sources to its liking, what is the proper way to go about doing
> source-to-source transformations? Are there commercial offerings that solve
> this problem? The undiscussion of these issues is prototypical of the Nix
> design documents and documentation.
> 
> From NixOS: A Purely Functional Linux Distribution,
> 
> _Runtime dependencies_ In Nix, we generally try to fix runtime
> dependencies at build time. This means that while a program may execute
> other programs or load dynamic libraries at runtime, the paths to those
> dependencies are hard-coded into the program at build time. For instance,
> for ELF executables, we set the RPATH in the executable such that it will
> find a statically determined set of library dependencies at runtime, rather
> than using a dynamic mechanism such as the LD_LIBRARY_PATH environment
> variable to look up libraries. This is important, because the use of such
> dynamic mechanisms makes it harder to run applications with conflicting
> dependencies at the same time (e.g., we might need Firefox linked against
> GTK 2.8 and Thunder bird linked against GTK 2.10). It also enhances
> determinism: a program will not suddenly behave differently on another
> system or under another user account because environment variables happen
> to be different. However, there is one case in NixOS and Nixpkgs of a
> library dependency that /must/ be overridable at runtime and cannot be
> fixed statically: the implementation of OpenGL to be used at runtime
> (libGL.so) which is hardware specific. We build applications that need
> OpenGL against Mesa, but add the impure (stateful) path
> /var/run/opengl-driver to the RPATH. The activate script syslinks that path
> to the actual OpenGL implementation selected by the configuration (e.g.,
> nvidiaDriver) to allow programs to use it.
> 
> [...]
> 
> _Build actions_ The Nix /model/ is that derivations are pure, that is,
> two builds of identical derivation should produce the same result in the
> Nix store. However, in contemporary operating systems, there is no way to
> actually enforce this model. Builders can use any impure source of
> information to produce the output, such as the system time, data downloaded
> from the network, or the current number of processes in the system as seen
> in /proc. It is trivial to construct a contrived builder that does such
> things. But build processes in the system as seen in /proc. But build
> processes generally do not, and instead are fairly determinisitc; impure
> influences such as the system time generally do not affect the runtime
> behavior of the package in question.
> 
> There are however frequent exceptions. First, many build processes are
> greatly affected by environment variables, such as PATH or CFLAGS.
> Therefore we clear the environment before starting a build (except for the
> attributes variable to a non-existent directory, because some derivations
> (such as Qt) try and read settings) from the user's home directory.
> 
> Second, almost all packages look for dependencies in impure locations such
> as /usr/bin and /usr/include. Indeed, the undeclared dependencies caused by
> this behavior are what motivated Nix in the first place: by storing
> packages in isolation from each other, we prevent undeclared build-time
> dependencies. In five years we haven't had a single instance of a package
> having an undeclared build-time dependency on another package /in the Nix
> store/, or having a runtime dependency in the Nix store not detected by the
> reference scanner. However, with Nix under other Linux distributions or
> operating systems, there have been numerous instances of packages affected
> by paths outside the Nix store. We prevent most of those impurities through
> a wrapper script around GCC and ld that ignores or fails on paths outside
> of the store. However, this cannot prevent undeclared dependencies such as
> direct calls to other programs, e.g., a Makefile running /usr/bin/yacc.
> 
> Since NixOS has no /bin, /usr and /lib, the effect of such impurities is
> greatly reduced. However, even in NixOS such impurities can occur. For
> instance, we recently encountered a problem with the build of the dbus
> package, which failed when /var/run/dbus didn't exist.
> 
> As a final example of impurity, some packages try to install files under a
> different location than $out. Nix causes such packages to /fail
> deterministically/ by executing builders under unprivileged UIDs that do
> not have write permisions to other store paths other than $out, let alone
> paths such as /bin. This packages must then be patched to make them
> well-behaved.
> 
> To ascertain how well these measures work in preventing impurities in
> NixOS, we performed two builds of the Nixpkgs collection on two different
> NixOS machines. This consisted of building 485 non-fetch url derivations.
> The output consisted of 165927 files and directories. Of these, there was
> only one /file name/ that differed between the two builds, namely in
> mono-1.1.4: a directory gac/IBM.Data.DB2/1.0.3008.37160_7c307b91aa13d208
> versus 1.0.3008.40191_7c307b91aa13d280. The differing number is likely
> derived from system time.
> 
> We then compared each file. There we differences in 5059 files, or 3.4% of
> all regular files. We inspected the nature of the differences: almost all
> were caused by timestamps being encoded in files, such as in Unix object
> files archives or compiled Python code. 1048 Emacs Lisp files differed
> because the hostname of the build machines were stored in the output.
> Filtering out these and other files types that are known to contain
> timestamps as well (such as a build process inserting the build time in a C
> string). This hypothesis is strongly0 supported by the fact that of those,
> only 42 (or 0.03%) had different files sizes. None of these content
> differences have ever caused an observable difference in behavior.
> 
> How exactly does the reference scanner detect runtime dependencies? Regex
> and sed hackery? Or the correct way, parsing each language into its
> abstract syntax tree (ast), walking that and finding references to unix
> level dependencies (both static and dynamic)? I assume the former, as the
> latter is a great deal of work and would have been mentioned. Also, the
> only complete C99 parser (i.e., one that takes into account all the GCC
> extensions used in the linux kernel) I'm aware of is the haskell package
> Language.C.AST - and nix doesn't use haskell.
> 
> The problem with anything other than traversing a language's ast is that
> you're forever stuck with an approximation of the input language, resulting
> in false positives etc. This is not new information.
> 
> Much of the New Jersey approach is about getting away with less than is
> necessary to get the /complete/ job done. E.g., perl, is all about doing as
> little as possible that can approximate the full solution, sort of the
> entertainment industry's special effects and make-believe works, which for
> all practical purposes /is/ the real thing. Regular expressions is a pretty
> good approximation to actually parsing the implicit language of the input,
> too, but the rub with all these 90% solutions is that you have /no/ idea
> when they return the wrong value because the approximation destroys any
> ability to determine correctness. Most of the time, however, the error is
> large enough to cause a crash of some sort, but there is no way to do
> transactions, either, so a crash usually causes a debugging and rescue
> session to recover the state prior to the crash. This is deemed acceptable
> in the New Jersery approach. The reason they think this also /should/ be
> acceptable is that they believe that getting it exactly right is more
> expensive than fixing things after crashes. Therefore, the whole language
> must be optimized for getting the first approximations run fast.
> 
> -- http://www.xach.com/naggum/articles/3244575386963745@naggum.no.html
> 
> Notice that the paper says,
> 
> by storing packages in isolation from each other, we prevent undeclared
> build-time dependencies. In five years we haven't had a single instance of
> a package having an undeclared build-time dependency on another package /in
> the Nix store/, or having a runtime dependency in the Nix store not
> detected by the reference scanner.
> 
> but fails to mention how many people used NixOS over those 5 years, how
> many times undeclared build time dependencies /outside/ of the Nix store
> were encountered or how many packages were in the Nix store over this time
> period. Is this not relevant information? As Naggum stated above: "the rub
> with these 90% solutions is that you have /no/ idea when they return the
> wrong value becuase the approximation destroys any ability to determine
> correctness." If say, most of the NixOS users are NixOS developers (which
> they are) and the reference scanner doesn't walk the ast of the programs in
> question (which it doesn't), no reported failures means exactly nothing,
> because there will be many code paths not encountered by its users due to
> the sheer complexity of the software being interfaced with (e.g., how many
> NixOS +developers+ users use emacs docview? Not many apparently).
> 
> There are other issues with these papers I'm going to skip over, such as
> the clearing of environment variables (the proper thing to do imo is to
> gensym them to prevent unwanted interactions and study how they're being
> used - filter for 'functional' builds...), failure to discuss why a new
> project is needed in the first place (why can't you just perform this
> computation via an extension to an existing project?), total wtf issues
> with the papers (who are they written for? One who needs the concept of
> "file system" explained is going to have nfi what emacs lisp or
> ~/what/all/the/slashes/signify) etc.
> 
> The heart of the matter is that unix (ostensibly[0]) plays host to many
> different philosophies of how to go about programming. Languages differ in
> their approach to build systems, package management, syntax and foreign
> function interfaces. To change the way many software packages are built in
> a semi-automated, non-ast-walking fashion is insane. Not to discuss this in
> the design documents is insane. NixOS has 46 contributors and the
> documentation is sufficiently general as to give each contributor his own
> wildly different interpretation of the scope of the project. As far as I
> can tell, were one to extrapolate from the given information to a set of
> concrete requirements we see that NixOS plans to rewrite the build scripts
> for every version of every project on unix. Again, this is insane. The
> correct thing to do in this situation is to realize the utter impossibility
> of the task that has been set forth and re-evaluate one's approach.[1]
> 
> Let's examine the reference scanner. What is the correct way to approach
> the problem? We know regular expressions cannot respect the semantics of a
> language and thus are (unless used as a part of a larger parser)
> inappropriate for meta-programming (source-to-source transformations).
> Thus, we must work by manipulating the ast of various languages, and then
> pretty printing the altered code into the language's concrete syntax.
> 
> Most languages don't offer the ability to do this, and one examines into
> e.g., Clang, he will see all sorts of nonsense about concrete/surface
> syntax, context free grammars and compiler technologies. This certainly
> can't all be necessary (hint: it isn't).
> 
> Consider the following mathematical expression:
> 
> (3 + 2) \* 8 / 3 \* 3^6
> 
> Fully parenthesizing yields:
> 
> (((3 + 2) \* 8) / (3 \* 3^6))
> 
> When computers execute programs, or humans mathematics, the order of
> operations must be taken into account. one way to notate the previous
> expression to remove such ambiguities present in mathematical notation is
> to move operators to the front of each parenthesized list, passing the
> remaining elements as its arguments. This is known as fully-parenthesized
> prefix notation.
> 
> (/ (\* (+ 3 2) 8) (\* 3 (^ 3 6)))
> 
> This notational scheme has a direct mapping to the program's ast, which
> can be rendered as
> 
> http://i.imgur.com/8TO5VcK.png
> 
> See the pattern? An s-expression (fully parenthesized prefix notation) is
> merely a serialization for the ast. Thus, manipulations of the sexpr
> correspond to manipulations of the ast. Languages with the vocabulary to
> manipulate the s-expression structure can manipulate themselves (their ast)
> just as easily as any other thusly structured information. It follows from
> this that all software 'tooling' and translation tasks, transparently
> become trees e.g., find me all things that call this function, reference
> this variable, modify all build scripts to take into account the new
> &optional argument in the updated library, etc. are viewed quite
> transparently (and correctly) as tree traversals.[2]
> 
> For whatever reason, many find s-expressions distasteful and spend much of
> their lives attempting to add the same meta-programming facilities to ALGOL
> derived languages. They all have failed. Not because of any sort of
> mechanical failing of the computer, but the human's inability to fully
> comprehend the parsing and syntactical schemes they're able to create
> (Ruby's parser is 10k lines of C, Clang's is >100k loc. Note that the
> entirety of SBCL is ~300k loc, and has much fat that could be trimmed off -
> http://www.cliki.net/Lisp%20-%20Next%20Generation).
> 
> Scala is a notable failure in this regard. Watch this video:
> 
> http://www.youtube.com/watch?v=TS1lpKBMkgg
> 
> Pay attention to 37:39-42:50 and you'll get to see Paul Phillips flipping
> out over ir/asts (same thing!). He even states his plan for the next 25
> years - attempt to solve a problem solved 50+ years ago (
> http://c2.com/cgi/wiki?LispOnePointFive).
> 
> In particular, I found these quotes quite pertinent.
> 
> "I want to programmatically generate asts and feed those"
> "Even though this is what everybody does it's kinda nuts, why is the
> canonical code representation a STRING?!"
> 
> (not everyone does this, just algol derivatives)
> 
> "The ast is going to be designed along side the VM"
> "I need a tight feedback loop on the thing that I'm working on right now"
> 
> Wait, like every common lisp compiler ever? 30+ years behind the times yo.
> 
> "the code that you look at, that ought to be a reflection of the AST. The
> canonical thing ought to be the tree, the code is a view of it.... It's
> trees that are fundamental, that's what we work with"
> 
> Lol. Gotcha.
> 
> "something not offered by our tremendously entangled compiler, which
> doesn't even have a clean parse tree. It's comical. Try to get back to the
> source from what you get out of the scala parser. To me, the minimum test
> of a parser is that it parses!"
> 
> Lol. 'Comical' is definitely the right word.
> 
> "modifiability is paramount. If it isn't straightforward to modify, it
> will never be any good. It will never be fast. It will never be correct.
> And it will eventually be replaced by something modifiable... after
> consuming as many hours as you feed it."
> 
> Again, 30+ yrs behind the times[3]:
> http://article.gmane.org/gmane.comp.java.clojure.user/34272
> 
> So what does all this have to do with NixOS?
> 
> Much of the complexity in NixOS originates in the failure to address why
> it isn't a trivial modification on an existing project. Were they to have
> honestly sized up the problem they'd end up at something like: people suck
> at both reading & programming, also asts are fundamental. They'd then
> realize that at some point you have to choose some languages and leave
> others, because not everyone has something to offer and writing fully
> compliant parsers for all the languages involved is about as entertaining
> as building pyramids. When one has decided on a particular scheme, one
> could set about implementing "the ability to save and restore parts of
> unix's dependency graph".
> 
> But by failing to address this complexity NixOS inherits it, and in
> practice, adds to it by the 'invention' of /yet another/ language created
> for no particular reason. 800+ existing languages[4] and /none of them/
> have the required properties? Nonsense. Allow me to anticipate your retorts:
> 
> "I need to know that my nix code is functional"
> 
> ``common lisp
> 
> ;; let's assume, for the sake of argument that you only want the symbols
> 
> ;;functional-lol', design-antipattern',the-type-gods-will-save-me' plus
> 
> ;; strings to occur in your 'language' in addition to strings and
> keywords. You
> ;; know that the functions these symbols describe are functional and thus,
> a
> ;; valid program is functional.
> ;;
> ;; here is how you validate a 'nix' ast.
> 
> (defun flatten (tree)
> "Traverses the tree in order, collecting non-null leaves into a list."
> (let (list)
> (labels ((traverse (subtree)
> (when subtree
> (if (consp subtree)
> (progn
> (traverse (car subtree))
> (traverse (cdr subtree)))
> (push subtree list)))))
> (traverse tree))
> (nreverse list)))
> 
> (defvar myast '(functional-lol (design-antipattern "death")
> (the-type-gods-wont-save-me "destruction and chaos! also, bunnies")))
> 
> (defun validate (ast)
> (every (lambda (k) (or (keywordp k) (and (symbolp k)
> (member k '(functional-lol design-antipattern the-type-gods-will-save-me)
> :test 'eq))
> (stringp k)))
> (flatten ast)))
> 
> (validate myast) ; => nil
> 
> "I don't want to require a whole compiler!"
> 
> By failing to make use of existing programs NixOS not only adds a language (compiler/interpreter), but the requirement for an Emacs mode (+1 more for every other editor!), custom syntax highlighting, extra crap for auto-completion etc. etc. One should instead make use of what already exists. As it stands SLOCCOUNT reports 26.3k loc, divided across 7 languages being are used to introduce another for the nix project. This number of languages alone is enough to guarantee that no one will ever understand the whole codebase on a rolling basis and have enough time to do much else with their life.
> 
> A preceptable analogy to the natural languages springs forth: if we created them for the same reason so-called professional programmers create programming languages, each new subculture would require a whole new alphabet/glyph scheme, phonetic system, grammatical structures etc. Though some surface features may be shared across languages, the underlying semantics they represent would change in unpredictable and often incompatible ways.[5]
> 
> "So, you want us to write lisp? What if something better comes along?"
> 
> You are faced with a choice - either learn from those who came before you, or spend the rest of your life fighting monstrosities of your own creation, attempting to eke out some order in all the chaos, be it the SDF/BNF format of a language's syntax or otherwise. In any case, if something better comes along, transforming your s-expression code into <powerful new notation> will be a straightforwards intern-level task[6].
> 
> Now to address some unanswered questions.
> 
> > If you like the Nix concepts you could implement StumpWM the way you like it, or you could just walk away.
> 
> You don't say.
> 
> > I'm also a little perplexed by the general tone and sense of entitlement but anyway... I'd like to address some of your points @gabriel-laddel .
> 
> You're in Mexico city and ask a bystander to direct you to the airport (your phone died, you lack a map and you're going to miss your plane unless you make it to the airport soon). He gives very specific instructions, which you write down and follow exactly. You reach the last instruction somewhere near the slums, missing your flight. As such, you swear loudly.
> 
> Is anyone entitled to correct directions? Of course not. I however, expect the /bare minimum/ of people giving correct directions and accurate descriptions of their projects, much like I expect my friends to brush their teeth regularly.
> 
> > There's an SDF representation of the syntax in @edolstra's PHD thesis starting on page 64, though I'm not sure if that would be entirely up to date. It also can be seen as acting as a design document, and lays out the thought and central metaphors behind Nix/OS pretty clearly.
> 
> If I say "jump in front of the bus on my mark, ready? 1, 2, 3 - JUMP!" it is clear what I'm asking/ordering, what is less clear is why I'd be asking/ordering someone to jump in front of a bus.
> 
> > :-) reminds me of classical Cathedral vs. Bazaar dilemma.
> 
> There are very few classics in the field of computing. We are at the very beginning of this journey and it hasn't even begun to get interesting yet. IMHO, the Cathedral vs. Bazaar isn't in anyway a dilemma or a classic. Linux was a failure 20 years ago, it is a failure today and any posturing otherwise is just that. See The UNIX-HATERS Handbook[0] for more information.
> 
> I find the contrast between these quotes accurately depicts the computing situation circa 2015.
> 
> > The process of constructing instruction tables should be very fascinating. There need be no real danger of it ever becoming a drudge, for any processes that are quite mechanical may be turned over to the machine itself.
> > 
> > -- Turing, A. M., 1946, Proposed electronic calculator, report for National Physical Laboratory, Teddington
> > 
> > for the present-day darkness in the programmer's world the programmers themselves are responsible and nobody else.
> > 
> > -- Dijkstra
> - Footnotes
> 
> [0] In actuality unix is mostly a pile of stupid, see: web.mit.edu/~simsong/www/ugh.pdf
> 
> [1]
> 
> > Suppose you're trying to find the best way to structure your description of something.  (Examples:  choosing the structure for a computer program to perform some task; or choosing the structure for a theory of physics.)
> > 
> > What you hope to find is the natural structure of what you're describing — a structure that affords a really beautiful, simple description.  When you strike the natural structure, a sort of resonance occurs, in which various subsidiary problems you may have had with your description just melt away, and the description practically writes itself.
> > 
> > But here's a problem that often occurs:  You've got a structure that affords a pleasing approximate description.  But as you try to tweak the description for greater precision, instead of the description getting simpler, as it should if you were really fine-tuning near the natural structure, instead the description gets more and more complicated.  What has happened, I suggest, is that you've got a local optimum in solution space, instead of the global optimum of the natural structure:  small changes in the structure won't work as well as the earlier approximation, and may not work at all, so fundamental improvement would require a large change to the structure.
> > 
> > -- http://fexpr.blogspot.com/2012/12/metaclassical-physics.html
> 
> [2] This scheme the surrounding ideas are so fundamental that they've sometime's referred to as "Maxwell's equations of Software". You can read more about Lisp and s-expressions elsewhere so I'll not repeat it here.
> http://www.defmacro.org/ramblings/lisp.htmlhttp://www.michaelnielsen.org/ddi/lisp-as-the-maxwells-equations-of-software/http://norvig.com/lispy.htmlhttp://norvig.com/lispy2.html
> 
> [3] This information re, Scala is interesting beyond the technicalities. Typesafe, the Scala company (has Martin Odersky as Chairman and Chief Scientist) has received 31 MM in funding. Coursera (who built everything in Scala) has received 85MM. I'll predict they'll eventually fail as they're out-competed by more intelligent adversaries, though both will (due the amount of funding and high-profile people involved, probably limp along for years to come).
> 
> Last I checked, Coursera already had fungus growing on it: something about, "usg-sponsored studies find that coursera is better than starving in Africa"
> 
> [4] http://en.wikipedia.org/wiki/List_of_programming_languages
> 
> [5]
> 
> The corresponding lisp narrative feels 'organic'. Consider the SBCL (steel bank common lisp) compiler. It is descended from CMUCL python compiler and uses some of its code, changing it as circumstances require (and of course, any transformations that needed automation were but a tree traversal away). Naggum also had some related thoughts:
> 
> > There is a simple and elegant answer to this question: Just learn Common
> > Lisp well first.  New languages are exciting to people who know mostly
> > new languages, so learn an old language before you learn new ones and get
> > out of the maelstrom that will drown you in ever new languages that add
> > nothing at all except some miniscule additional feature from another
> > language that someone needed to make a whole new language to implement
> > because he did not know (Common) Lisp to begin with.  A "new" language
> > that differs from the rest of the crop by one or a couple features is
> > proof positive that both what it came from and what it has become are
> > mutations about to die.  There are tens if not hundreds of thousands of
> > such "languages" that people have invented over the yeare, for all sorts
> > of weird purposes where they just could not use whatever language they
> > were already using, could not extend it, and could not fathom how to
> > modify its tools without making a whole new language.  They never stopped
> > to think about how horribly wasteful this is, they just went on to create
> > yet another language called Dodo, the Titanic, Edsel, Kyoto-agreement...
> > 
> > -- Erik Naggum, http://www.xach.com/naggum/articles/3206985430398054@naggum.net.html
> 
> [6] This could be largely automated, but that is a discussion for another day.
> 
> —
> 
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-73422170.
